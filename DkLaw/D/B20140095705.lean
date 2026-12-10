import DkLaw.Basic

namespace DkLaw.D.B20140095705
open DkLaw

def law : Law :=
  ⟨"B20140095705", "/eli/lta/2014/957", "BEKH",
   "Bekendtgørelse om sterilisation og kastration", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "110", 0⟩, ⟨"§ 2, stk. 1", "2", 2⟩, ⟨"§ 2, stk. 1", "2", 3⟩, ⟨"§ 2, stk. 1", "2", 4⟩, ⟨"§ 2, stk. 1", "2", 5⟩, ⟨"§ 2, stk. 1", "2", 6⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "2", 6⟩, ⟨"§ 5", "1", 4⟩, ⟨"§ 7", "1", 1⟩, ⟨"§ 7", "1", 4⟩, ⟨"§ 7", "1", 5⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 4", "§ 110", "missing_para"⟩, ⟨"§ 7", "§ 1, stk. 5", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140095705
