import DkLaw.Basic

namespace DkLaw.D.A19990031730
open DkLaw

def law : Law :=
  ⟨"A19990031730", "/eli/lta/1999/317", "LOVH",
   "Lov om forlængelse og fornyelse af overenskomster og aftaler for sygeplejersker, radiografer, hjemmesygeplejersker m. fl.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 2", "1", 0⟩, ⟨"§ 7, stk. 2", "2", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 8", "7 a", 0⟩, ⟨"§ 8", "1", 0⟩, ⟨"§ 8", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8", "§ 7 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19990031730
