import DkLaw.Basic

namespace DkLaw.D.B20140063705
open DkLaw

def law : Law :=
  ⟨"B20140063705", "/eli/lta/2014/637", "BEKH",
   "Bekendtgørelse om tilskud til retshjælpskontorer og advokatvagter", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 5", "8", 0⟩, ⟨"§ 4, stk. 6", "3", 2⟩, ⟨"§ 4, stk. 6", "4", 1⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 2", "4", 0⟩, ⟨"§ 6, stk. 3", "3", 2⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 8, stk. 1", "4", 1⟩, ⟨"§ 11, stk. 1", "1", 1⟩, ⟨"§ 11, stk. 1", "2", 1⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140063705
