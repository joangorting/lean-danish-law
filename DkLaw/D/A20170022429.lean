import DkLaw.Basic

namespace DkLaw.D.A20170022429
open DkLaw

def law : Law :=
  ⟨"A20170022429", "/eli/lta/2017/224", "LBKH",
   "Bekendtgørelse af lov om miljøbidrag og godtgørelse i forbindelse med ophugning og skrotning af biler", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 6, []⟩ (.node .leaf "6" ⟨"active", 5, []⟩ .leaf))) "7" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "7 a" ⟨"active", 2, []⟩ .leaf) "7 b" ⟨"active", 1, []⟩ .leaf) "7 c" ⟨"repealed", 0, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)) "8 a" ⟨"active", 2, []⟩ (.node (.node .leaf "8 b" ⟨"active", 1, []⟩ .leaf) "8 c" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 2", "2", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 1", "6", 5⟩, ⟨"§ 7, stk. 2", "6", 5⟩, ⟨"§ 7 b", "6", 5⟩, ⟨"§ 8 a, stk. 2", "8 a", 1⟩, ⟨"§ 8 b", "7", 2⟩, ⟨"§ 8 c, stk. 1", "8 b", 0⟩, ⟨"§ 9, stk. 1", "5", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170022429
