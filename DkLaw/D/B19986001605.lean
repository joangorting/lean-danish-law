import DkLaw.Basic

namespace DkLaw.D.B19986001605
open DkLaw

def law : Law :=
  ⟨"B19986001605", "/eli/retsinfo/1998/60016", "BEKH",
   "Bekendtgørelse om Dråby Vig Vildtreservat", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "3", 1⟩, ⟨"§ 6, stk. 1", "3", 1⟩, ⟨"§ 8, stk. 1", "37", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "7", 0⟩, ⟨"§ 10", "54", 1⟩, ⟨"§ 10", "37", 0⟩, ⟨"§ 10", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8, stk. 1", "§ 37", "missing_para"⟩, ⟨"§ 10", "§ 54", "missing_para"⟩, ⟨"§ 10", "§ 37", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19986001605
