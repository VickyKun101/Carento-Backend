// Asynchronous API Fetch Function using ES6+ async/await syntax
// export async function fetchAvailableVehicles(category: string) {
//     try {
//         const response = await fetch(`https://api.carento.com/v1/vehicles?cat=${category}`);
//         if (!response.ok) {
//             throw new Error(`HTTP error! status: ${response.status}`);
//         }
//         const data = await response.json();
//         console.log("Vehicles loaded successfully:", data);
//         return data.vehicles;
//     } catch (error) {
//         console.error("Failed to load fleet data:", error);
//         alert("Unable to fetch available vehicles. Please check network.");
//     }
// }
