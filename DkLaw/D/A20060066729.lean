import DkLaw.Basic

namespace DkLaw.D.A20060066729
open DkLaw

def law : Law :=
  ⟨"A20060066729", "/eli/lta/2006/667", "LBKH",
   "Bekendtgørelse af lov om forsvarets personel", "Personelloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"repealed", 0, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "11 a" ⟨"active", 4, []⟩ .leaf) "11 b" ⟨"active", 3, []⟩ .leaf)) "11 c" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "11 d" ⟨"active", 1, []⟩ .leaf) "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "13 a" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf))) "15" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 5, []⟩ .leaf) "5" ⟨"repealed", 0, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"repealed", 0, []⟩ .leaf) "8 a" ⟨"repealed", 0, []⟩ (.node (.node .leaf "9" ⟨"active", 4, []⟩ .leaf) "9 a" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 1, stk. 2", "11", 2⟩, ⟨"§ 1, stk. 2", "11 a", 0⟩, ⟨"§ 1, stk. 2", "11 d", 0⟩, ⟨"§ 1, stk. 4", "13 a", 0⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 7", "9", 1⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 11 b, stk. 1", "11 a", 1⟩, ⟨"§ 11 c", "11 a", 1⟩, ⟨"§ 11 d", "11 a", 1⟩, ⟨"§ 16, stk. 2", "2", 0⟩, ⟨"§ 16, stk. 2", "6", 0⟩, ⟨"§ 16, stk. 2", "5", 0⟩, ⟨"§ 16, stk. 2", "17", 0⟩, ⟨"§ 16, stk. 2", "11 a", 4⟩, ⟨"§ 16, stk. 2", "3", 0⟩, ⟨"§ 16, stk. 2", "40", 1⟩, ⟨"§ 16, stk. 2", "41", 0⟩, ⟨"§ 16, stk. 2", "3", 1⟩, ⟨"§ 16, stk. 2", "3", 2⟩, ⟨"§ 16, stk. 2", "13 a", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 16, stk. 2", "§ 5", "repealed_para"⟩, ⟨"§ 16, stk. 2", "§ 17", "missing_para"⟩, ⟨"§ 16, stk. 2", "§ 40", "missing_para"⟩, ⟨"§ 16, stk. 2", "§ 41", "missing_para"⟩, ⟨"§ 16, stk. 2", "§ 3, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20060066729
