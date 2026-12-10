import DkLaw.Basic

namespace DkLaw.D.A19480007930
open DkLaw

def law : Law :=
  ⟨"A19480007930", "/eli/lta/1948/79", "LOVH",
   "Lov om Adgang for Biskopper til Fritagelse i visse Tilfælde for at føre Tilsyn med en Menighed og dennes Præster (* 1)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 0⟩, ⟨"§ 4, stk. 1", "34", 0⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 8", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 1", "§ 34", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19480007930
