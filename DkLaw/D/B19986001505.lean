import DkLaw.Basic

namespace DkLaw.D.B19986001505
open DkLaw

def law : Law :=
  ⟨"B19986001505", "/eli/retsinfo/1998/60015", "BEKH",
   "Bekendtgørelse om Tissø Vildtreservat", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 10", "54", 1⟩, ⟨"§ 10", "3", 0⟩, ⟨"§ 10", "7", 0⟩, ⟨"§ 10", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 10", "§ 54", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19986001505
