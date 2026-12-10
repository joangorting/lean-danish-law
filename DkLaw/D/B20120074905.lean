import DkLaw.Basic

namespace DkLaw.D.B20120074905
open DkLaw

def law : Law :=
  ⟨"B20120074905", "/eli/lta/2012/749", "BEKH",
   "Bekendtgørelse om standardvedtægt for institutioner for erhvervsrettet uddannelse", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 5, stk. 1", "1", 2⟩, ⟨"§ 5, stk. 1", "7", 3⟩, ⟨"§ 5, stk. 2", "6", 2⟩, ⟨"§ 5, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 3", "12", 2⟩, ⟨"§ 5, stk. 3", "12", 3⟩, ⟨"§ 5, stk. 3", "16", 0⟩, ⟨"§ 7", "8", 1⟩, ⟨"§ 7", "3", 0⟩, ⟨"§ 9", "4", 1⟩, ⟨"§ 9", "4", 2⟩, ⟨"§ 10, stk. 1", "8", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 1", "§ 7, stk. 3", "stk_out_of_range"⟩, ⟨"§ 5, stk. 3", "§ 12", "missing_para"⟩, ⟨"§ 5, stk. 3", "§ 12", "missing_para"⟩, ⟨"§ 5, stk. 3", "§ 16", "missing_para"⟩, ⟨"§ 9", "§ 4, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120074905
