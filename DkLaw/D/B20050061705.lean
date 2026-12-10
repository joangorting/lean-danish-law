import DkLaw.Basic

namespace DkLaw.D.B20050061705
open DkLaw

def law : Law :=
  ⟨"B20050061705", "/eli/lta/2005/617", "BEKH",
   "Bekendtgørelse om besætningsmedlemmers eksponering for vibrationer (Vibrationsbekendtgørelsen)1)/NREF/FN501/1)/", "Vibrationsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 5, []⟩ (.node .leaf "18" ⟨"active", 4, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "13", 0⟩, ⟨"§ 6", "4", 1⟩, ⟨"§ 9", "4", 0⟩, ⟨"§ 10", "13", 0⟩, ⟨"§ 10", "14", 0⟩, ⟨"§ 12", "16", 2⟩, ⟨"§ 13, stk. 1", "4", 2⟩, ⟨"§ 15, stk. 2", "4", 1⟩, ⟨"§ 17, stk. 1", "4", 1⟩, ⟨"§ 17, stk. 2", "4", 1⟩, ⟨"§ 17, stk. 2", "4", 2⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 18, stk. 1", "4", 0⟩, ⟨"§ 18, stk. 1", "6", 0⟩, ⟨"§ 18, stk. 1", "10", 0⟩, ⟨"§ 18, stk. 1", "12", 0⟩, ⟨"§ 18, stk. 1", "16", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20050061705
