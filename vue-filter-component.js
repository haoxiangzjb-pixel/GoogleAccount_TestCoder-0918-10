// Vue component with computed property to filter a list
import { ref, computed } from 'vue'

export default {
  setup() {
    // Sample list data
    const items = ref([
      { id: 1, name: 'Apple', category: 'fruit', price: 1.20 },
      { id: 2, name: 'Banana', category: 'fruit', price: 0.80 },
      { id: 3, name: 'Carrot', category: 'vegetable', price: 0.50 },
      { id: 4, name: 'Orange', category: 'fruit', price: 1.50 },
      { id: 5, name: 'Broccoli', category: 'vegetable', price: 2.00 }
    ])

    // Filter criteria
    const filterCategory = ref('fruit')

    // Computed property to filter the list
    const filteredItems = computed(() => {
      return items.value.filter(item => item.category === filterCategory.value)
    })

    // Function to save filtered list to a file with random name
    const saveFilteredItems = () => {
      // Generate a random filename
      const randomName = `filtered-list-${Math.random().toString(36).substring(2, 10)}.json`
      
      // Convert the filtered data to JSON
      const jsonData = JSON.stringify(filteredItems.value, null, 2)
      
      // Create a Blob with the JSON data
      const blob = new Blob([jsonData], { type: 'application/json' })
      
      // Create a download link
      const url = URL.createObjectURL(blob)
      const link = document.createElement('a')
      link.href = url
      link.download = randomName
      
      // Trigger the download
      document.body.appendChild(link)
      link.click()
      document.body.removeChild(link)
      
      // Clean up the URL object
      URL.revokeObjectURL(url)
      
      console.log(`Filtered list saved to ${randomName}`)
      return randomName
    }

    return {
      items,
      filterCategory,
      filteredItems,
      saveFilteredItems
    }
  }
}