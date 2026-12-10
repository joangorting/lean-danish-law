import DkLaw.Basic

namespace DkLaw.D.B20240173305
open DkLaw

def law : Law :=
  ⟨"B20240173305", "/eli/lta/2024/1733", "BEKH",
   "Bekendtgørelse om kommuners indberetninger og erklæringer efter elforsyningslovens §§ 37 og 37 a, varmeforsyningslovens §§ 23 l og 23 m og §§ 12 og 13 i lov om CO2-fangstaktiviteter i forsyningssektor", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 8, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 8, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "11", 5⟩, ⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 1", "5", 3⟩, ⟨"§ 5, stk. 2", "13", 1⟩, ⟨"§ 5, stk. 2", "5", 3⟩, ⟨"§ 6, stk. 1", "3", 4⟩, ⟨"§ 6, stk. 1", "3", 5⟩, ⟨"§ 6, stk. 4", "8", 2⟩, ⟨"§ 6, stk. 7", "3", 2⟩, ⟨"§ 6, stk. 7", "3", 3⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 1", "3", 1⟩, ⟨"§ 8, stk. 1", "3", 2⟩, ⟨"§ 8, stk. 1", "3", 3⟩, ⟨"§ 8, stk. 2", "3", 1⟩, ⟨"§ 8, stk. 2", "3", 2⟩, ⟨"§ 8, stk. 2", "3", 3⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9", "3", 2⟩, ⟨"§ 9", "3", 3⟩, ⟨"§ 9", "4", 2⟩, ⟨"§ 9", "12", 0⟩, ⟨"§ 10", "4", 1⟩, ⟨"§ 10", "4", 2⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 10", "10", 0⟩, ⟨"§ 11, stk. 1", "4", 2⟩, ⟨"§ 11, stk. 3", "12", 0⟩, ⟨"§ 11, stk. 6", "4", 2⟩, ⟨"§ 11, stk. 6", "11", 1⟩, ⟨"§ 11, stk. 6", "11", 2⟩, ⟨"§ 11, stk. 6", "11", 3⟩, ⟨"§ 11, stk. 6", "11", 4⟩, ⟨"§ 11, stk. 6", "11", 5⟩, ⟨"§ 13, stk. 1", "3", 1⟩, ⟨"§ 13, stk. 1", "4", 1⟩, ⟨"§ 13, stk. 1", "13", 3⟩, ⟨"§ 13, stk. 1", "14", 0⟩, ⟨"§ 13, stk. 1", "15", 0⟩, ⟨"§ 13, stk. 2", "3", 2⟩, ⟨"§ 13, stk. 2", "3", 3⟩, ⟨"§ 13, stk. 2", "4", 2⟩, ⟨"§ 14", "3", 1⟩, ⟨"§ 14", "3", 0⟩, ⟨"§ 14", "5", 0⟩, ⟨"§ 14", "12", 0⟩, ⟨"§ 14", "3", 2⟩, ⟨"§ 14", "3", 3⟩, ⟨"§ 14", "4", 2⟩, ⟨"§ 14", "3", 5⟩, ⟨"§ 14", "9", 0⟩, ⟨"§ 14", "8", 2⟩, ⟨"§ 15, stk. 1", "4", 1⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 1", "10", 0⟩, ⟨"§ 15, stk. 1", "11", 0⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 16", "11", 4⟩, ⟨"§ 17, stk. 2", "3", 1⟩, ⟨"§ 17, stk. 2", "4", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240173305
