import DkLaw.Basic

namespace DkLaw.D.B20250059105
open DkLaw

def law : Law :=
  ⟨"B20250059105", "/eli/lta/2025/591", "BEKH",
   "Bekendtgørelse om pulje til fremme af el-delebiler", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 9, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 10, stk. 9", "11", 0⟩, ⟨"§ 10, stk. 9", "13", 0⟩, ⟨"§ 11", "9", 2⟩, ⟨"§ 11", "10", 9⟩, ⟨"§ 12, stk. 2", "10", 5⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13", "11", 0⟩, ⟨"§ 13", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250059105
