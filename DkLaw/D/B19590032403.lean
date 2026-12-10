import DkLaw.Basic

namespace DkLaw.D.B19590032403
open DkLaw

def law : Law :=
  ⟨"B19590032403", "/eli/lta/1959/324", "ANDH",
   "Anordning om fælles fiskeri i Flensborg inderfjord.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 0⟩, ⟨"§ 3", "173", 0⟩, ⟨"§ 5", "7", 0⟩, ⟨"§ 12", "2", 1⟩, ⟨"§ 12", "1", 0⟩, ⟨"§ 14", "2", 0⟩, ⟨"§ 16", "2", 2⟩, ⟨"§ 17", "2", 2⟩, ⟨"§ 17", "2", 1⟩, ⟨"§ 17", "6", 0⟩, ⟨"§ 17", "13", 0⟩, ⟨"§ 17", "14", 2⟩, ⟨"§ 17", "14", 3⟩, ⟨"§ 18", "2", 2⟩, ⟨"§ 18", "2", 1⟩, ⟨"§ 18", "6", 1⟩, ⟨"§ 18", "7", 1⟩, ⟨"§ 18", "7", 2⟩, ⟨"§ 18", "7", 5⟩, ⟨"§ 18", "7", 6⟩, ⟨"§ 18", "7", 7⟩, ⟨"§ 18", "8", 0⟩, ⟨"§ 18", "12", 0⟩, ⟨"§ 18", "14", 2⟩, ⟨"§ 18", "14", 3⟩, ⟨"§ 19", "2", 1⟩, ⟨"§ 19", "8", 0⟩, ⟨"§ 19", "11", 0⟩, ⟨"§ 19", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3", "§ 173", "missing_para"⟩, ⟨"§ 16", "§ 2, stk. 2", "stk_out_of_range"⟩, ⟨"§ 17", "§ 2, stk. 2", "stk_out_of_range"⟩, ⟨"§ 17", "§ 14, stk. 2", "stk_out_of_range"⟩, ⟨"§ 17", "§ 14, stk. 3", "stk_out_of_range"⟩, ⟨"§ 18", "§ 2, stk. 2", "stk_out_of_range"⟩, ⟨"§ 18", "§ 7, stk. 2", "stk_out_of_range"⟩, ⟨"§ 18", "§ 7, stk. 5", "stk_out_of_range"⟩, ⟨"§ 18", "§ 7, stk. 6", "stk_out_of_range"⟩, ⟨"§ 18", "§ 7, stk. 7", "stk_out_of_range"⟩, ⟨"§ 18", "§ 14, stk. 2", "stk_out_of_range"⟩, ⟨"§ 18", "§ 14, stk. 3", "stk_out_of_range"⟩, ⟨"§ 19", "§ 2, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19590032403
