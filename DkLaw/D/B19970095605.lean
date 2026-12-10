import DkLaw.Basic

namespace DkLaw.D.B19970095605
open DkLaw

def law : Law :=
  ⟨"B19970095605", "/eli/lta/1997/956", "BEKH",
   "Bekendtgørelse om koncession til livsforsikringsselskaber (* 1)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "5", 1⟩, ⟨"§ 1, stk. 3", "5", 2⟩, ⟨"§ 2", "5", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19970095605
