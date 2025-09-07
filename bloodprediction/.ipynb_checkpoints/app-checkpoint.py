from flask import Flask, render_template, request
import numpy as np
import pickle

app = Flask(__name__)

# Load your trained models (make sure you saved them as .pkl files earlier)
linear_model = pickle.load(open("linear_model.pkl", "rb"))
tree_model = pickle.load(open("tree_model.pkl", "rb"))
rf_model = pickle.load(open("rf_model.pkl", "rb"))

@app.route("/")
def home():
    return render_template("index.html")

@app.route("/predict", methods=["POST"])
def predict():
    if request.method == "POST":
        # Get form values
        month = int(request.form["Month"])
        day_of_week = int(request.form["DayOfWeek"])
        past_requests = float(request.form["PastRequests"])
        temperature = float(request.form["Temperature"])
        holiday = int(request.form["Holiday"])

        # Blood type one-hot encoding
        blood_types = ["bl_A+", "bl_A-", "bl_AB+", "bl_AB-", "bl_B+", "bl_B-", "bl_O+", "bl_O-"]
        blood_values = [1 if bt in request.form.getlist("BloodType") else 0 for bt in blood_types]

        # Region one-hot encoding
        regions = ["rg_Colombo", "rg_Galle", "rg_Jaffna", "rg_Kandy"]  # extend if needed
        selected_region = request.form["Region"]
        region_values = [1 if r == selected_region else 0 for r in regions]

        # Combine into feature vector
        features = np.array([[month, day_of_week, past_requests, temperature, holiday] + blood_values + region_values])

        # Select model
        selected_model = request.form["Model"]
        if selected_model == "linear":
            prediction = linear_model.predict(features)[0]
        elif selected_model == "tree":
            prediction = tree_model.predict(features)[0]
        else:
            prediction = rf_model.predict(features)[0]

        return render_template("index.html", prediction=round(prediction, 2))

if __name__ == "__main__":
    app.run(debug=True)
