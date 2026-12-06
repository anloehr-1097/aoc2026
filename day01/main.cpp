#include <algorithm>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <istream>
#include <string>
#include <unordered_map>
#include <vector>
int main() {

  auto path = std::filesystem::path("./input.txt");
  auto file_exists = std::filesystem::exists(path);
  if (!file_exists) {
    std::cerr << "File at " << path << "does not exist." << std::endl;
    return 1;
  };

  std::ifstream f{path.string()};

  std::string line;
  std::unordered_map<int, int> lmap{};
  while (std::getline(f, line)) {
    auto idx = std::stoi(line);
    std::cout << "Value: " << idx << std::endl;
    if (lmap.count(idx) == 0) {
      lmap.insert({idx, 1});
    } else {

      auto val = lmap.at(idx);
      val++;
      lmap[idx] = val;
    }
  };
  std::vector<std::pair<int, int>> res;
  res.reserve(lmap.size());
  for (auto [k, v] : lmap) {
    res.push_back({k, v});
  }
  std::sort(res.begin(), res.end(),
            [](const auto &a, const auto &b) { return a.second > b.second; });

  auto first = res[0].first;
  auto second = res[1].first;
  auto third = res[2].first;

  std::cout << first << ", " << second << ", " << third;

  std::cout << "Mult: " << first * second * third << std::endl;

  return 0;
}
