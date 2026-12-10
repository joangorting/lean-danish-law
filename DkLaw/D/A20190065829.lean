import DkLaw.Basic

namespace DkLaw.D.A20190065829
open DkLaw

def law : Law :=
  ⟨"A20190065829", "/eli/lta/2019/658", "LBKH",
   "Bekendtgørelse af lov om det europæiske andelsselskab (SCE-loven)", "SCE-loven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "14 a" ⟨"active", 9, []⟩ .leaf))) "14 b" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14 c" ⟨"active", 1, []⟩ .leaf) "14 d" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf)) "16" ⟨"active", 2, []⟩ (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 5, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 5", "4", 4⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 13, stk. 2", "14 a", 0⟩, ⟨"§ 13, stk. 3", "14 a", 0⟩, ⟨"§ 14 a, stk. 3", "14", 2⟩, ⟨"§ 14 a, stk. 7", "14 a", 3⟩, ⟨"§ 14 a, stk. 7", "14 a", 6⟩, ⟨"§ 14 a, stk. 9", "14 a", 1⟩, ⟨"§ 14 a, stk. 9", "14 a", 3⟩, ⟨"§ 14 c", "14", 0⟩, ⟨"§ 14 d, stk. 1", "14 a", 0⟩, ⟨"§ 14 d, stk. 2", "14 a", 6⟩, ⟨"§ 14 d, stk. 2", "15 c", 1⟩, ⟨"§ 14 d, stk. 3", "14 d", 2⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 2", "13", 0⟩, ⟨"§ 19, stk. 1", "5", 4⟩, ⟨"§ 19, stk. 1", "14 a", 3⟩, ⟨"§ 19, stk. 1", "14 a", 5⟩, ⟨"§ 19, stk. 1", "14 a", 6⟩, ⟨"§ 20", "6", 0⟩, ⟨"§ 20", "8", 0⟩, ⟨"§ 20", "9", 0⟩, ⟨"§ 21, stk. 2", "6", 0⟩, ⟨"§ 21, stk. 2", "8", 0⟩, ⟨"§ 21, stk. 2", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 14 d, stk. 2", "§ 15 c", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20190065829
