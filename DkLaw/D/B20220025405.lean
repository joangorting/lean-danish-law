import DkLaw.Basic

namespace DkLaw.D.B20220025405
open DkLaw

def law : Law :=
  ⟨"B20220025405", "/eli/lta/2022/254", "BEKH",
   "Bekendtgørelse om tilskud til fiskeri, natur og miljø", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 6, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 8, []⟩ .leaf) "18" ⟨"active", 7, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 5, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 2, []⟩ .leaf)) "24" ⟨"active", 3, []⟩ (.node (.node .leaf "25" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 7, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 2", "1", 1⟩, ⟨"§ 7, stk. 5", "1", 1⟩, ⟨"§ 8", "7", 5⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 8", "13", 0⟩, ⟨"§ 9", "1", 1⟩, ⟨"§ 10, stk. 1", "1", 1⟩, ⟨"§ 10, stk. 2", "1", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "1", 1⟩, ⟨"§ 10, stk. 5", "10", 4⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 2", "10", 0⟩, ⟨"§ 11, stk. 2", "7", 2⟩, ⟨"§ 12, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 1", "1", 1⟩, ⟨"§ 12, stk. 1", "18", 0⟩, ⟨"§ 13, stk. 5", "7", 7⟩, ⟨"§ 14", "16", 2⟩, ⟨"§ 14", "13", 6⟩, ⟨"§ 15, stk. 1", "1", 1⟩, ⟨"§ 15, stk. 2", "1", 1⟩, ⟨"§ 16, stk. 2", "15", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 4", "10", 0⟩, ⟨"§ 17, stk. 6", "7", 5⟩, ⟨"§ 17, stk. 6", "7", 7⟩, ⟨"§ 17, stk. 8", "18", 1⟩, ⟨"§ 18, stk. 1", "16", 0⟩, ⟨"§ 18, stk. 1", "16", 3⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 20", "8", 0⟩, ⟨"§ 20", "9", 2⟩, ⟨"§ 21, stk. 1", "12", 0⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 5", "12", 1⟩, ⟨"§ 22", "12", 1⟩, ⟨"§ 25, stk. 3", "7", 2⟩, ⟨"§ 25, stk. 3", "25", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 20", "§ 9, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220025405
