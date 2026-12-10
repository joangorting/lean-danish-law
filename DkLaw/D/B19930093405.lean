import DkLaw.Basic

namespace DkLaw.D.B19930093405
open DkLaw

def law : Law :=
  ⟨"B19930093405", "/eli/lta/1993/934", "BEKH",
   "Bekendtgørelse om fritagelse for mødepligt ved redningsberedskabet og forsvaret under krise eller krig (designering)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 3", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19930093405
