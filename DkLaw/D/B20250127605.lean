import DkLaw.Basic

namespace DkLaw.D.B20250127605
open DkLaw

def law : Law :=
  ⟨"B20250127605", "/eli/lta/2025/1276", "BEKH",
   "Bekendtgørelse om gennemførelse af et bygge- og anlægsprojekt i forbindelse med etablering af national ammunitionsproduktion i Elling", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 2", "1", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 7", "1", 0⟩, ⟨"§ 8", "1", 0⟩, ⟨"§ 9", "1", 0⟩, ⟨"§ 10", "1", 0⟩, ⟨"§ 11", "1", 0⟩, ⟨"§ 12", "1", 0⟩, ⟨"§ 13, stk. 1", "1", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "1", 0⟩, ⟨"§ 14, stk. 1", "1", 0⟩, ⟨"§ 14, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250127605
