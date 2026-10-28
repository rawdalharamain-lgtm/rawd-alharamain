function searchPlaces() {
const location = document.getElementById("location").value;

const age = document.getElementById("age").value;

const service = document.getElementById("service").value;


if (
    location === "اختاري الموقع" ||
    age === "اختاري عمر الطفل" ||
    service === "اختاري الخدمة"
) {

    alert("فضلاً حددي جميع الخيارات أولاً");

    return;
}



alert(
    "تم البحث عن الأماكن المناسبة لطفلك 🌿"
);
}
function goToMap(value) {

    if (value === "current") {

        window.location.href = "map.html";

    }

}
function goToMap(value) {

    if (value === "current") {

        window.location.href = "map.html";

    }

}