# Create a multidimensional array in Julia
# Creating a 3-dimensional array (2x3x2)
array_3d = Array{Int64, 3}(undef, 2, 3, 2)

# Fill the array with some values
for i in 1:2
    for j in 1:3
        for k in 1:2
            array_3d[i, j, k] = i * 100 + j * 10 + k
        end
    end
end

# Print the array to verify
println("3D Array:")
println(array_3d)

# Create a random filename
random_filename = "array_data_" * string(rand(UInt32)) * ".dat"

# Save the array to the file
open(random_filename, "w") do io
    serialize(io, array_3d)
end

println("Array saved to file: ", random_filename)

# Alternative: save as JLD2 file (requires JLD2 package)
# Using BSON format as another alternative
using Pkg
Pkg.add("BSON")
using BSON

bson_filename = "array_data_" * string(rand(UInt32)) * ".bson"
BSON.bson(bson_filename, Dict(:array_3d => array_3d))
println("Array also saved to BSON file: ", bson_filename)