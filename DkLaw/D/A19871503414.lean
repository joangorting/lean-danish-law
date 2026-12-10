import DkLaw.Basic

namespace DkLaw.D.A19871503414
open DkLaw

def law : Law :=
  ⟨"A19871503414", "/eli/retsinfo/1987/15034", "DSKH",
   "Datasammenskrivning af lov om statshospitalernes overførelse til amtskommunerne", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 8, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "17", 3⟩, ⟨"§ 4, stk. 3", "17", 4⟩, ⟨"§ 4, stk. 3", "17", 5⟩, ⟨"§ 5, stk. 2", "17", 3⟩, ⟨"§ 5, stk. 2", "17", 4⟩, ⟨"§ 5, stk. 2", "17", 5⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 2", "1", 0⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 7, stk. 7", "1", 0⟩, ⟨"§ 7, stk. 7", "7", 6⟩, ⟨"§ 7, stk. 8", "7", 6⟩, ⟨"§ 7, stk. 8", "7", 7⟩, ⟨"§ 9, stk. 1", "115", 0⟩, ⟨"§ 9, stk. 1", "121", 0⟩, ⟨"§ 9, stk. 1", "122", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 3", "§ 17", "missing_para"⟩, ⟨"§ 4, stk. 3", "§ 17", "missing_para"⟩, ⟨"§ 4, stk. 3", "§ 17", "missing_para"⟩, ⟨"§ 5, stk. 2", "§ 17", "missing_para"⟩, ⟨"§ 5, stk. 2", "§ 17", "missing_para"⟩, ⟨"§ 5, stk. 2", "§ 17", "missing_para"⟩, ⟨"§ 9, stk. 1", "§ 115", "missing_para"⟩, ⟨"§ 9, stk. 1", "§ 121", "missing_para"⟩, ⟨"§ 9, stk. 1", "§ 122", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19871503414
