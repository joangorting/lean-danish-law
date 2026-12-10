import DkLaw.Basic

namespace DkLaw.D.B20140133905
open DkLaw

def law : Law :=
  ⟨"B20140133905", "/eli/lta/2014/1339", "BEKH",
   "Bekendtgørelse om brandværnsforanstaltninger ved afbrænding, brug af ild, lys, varmekilder m.v.", "Afbrændingsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 7, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 2", "4", 2⟩, ⟨"§ 6, stk. 2", "3", 0⟩, ⟨"§ 6, stk. 2", "4", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 12, stk. 1", "3", 0⟩, ⟨"§ 12, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 1", "9", 0⟩, ⟨"§ 13, stk. 1", "6", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 17, stk. 1", "3", 0⟩, ⟨"§ 17, stk. 1", "4", 0⟩, ⟨"§ 17, stk. 1", "6", 0⟩, ⟨"§ 17, stk. 1", "8", 0⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 17, stk. 1", "5", 0⟩, ⟨"§ 17, stk. 1", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140133905
