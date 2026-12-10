import DkLaw.Basic

namespace DkLaw.D.A19950033030
open DkLaw

def law : Law :=
  ⟨"A19950033030", "/eli/lta/1995/330", "LOVH",
   "Lov om forlængelse og fornyelse af overenskomster og aftaler for sygeplejersker, radiografer, sundhedsplejersker, hjemmesygeplejersker, hospitalslaboranter m.fl.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 9, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "4", 0⟩, ⟨"§ 2", "4", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 3, stk. 6", "3", 2⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "3", 2⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 2", "2", 0⟩, ⟨"§ 8", "1", 0⟩, ⟨"§ 8", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19950033030
