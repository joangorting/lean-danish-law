import DkLaw.Basic

namespace DkLaw.D.A19120015330
open DkLaw

def law : Law :=
  ⟨"A19120015330", "/eli/lta/1912/153", "LOVH",
   "Lov om Omsætning til det metriske System af Maal- og Vægtangivelser efter de hidtil gældende Systemer i bestaande Love m.m.*)", "",
   (.node (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 1, []⟩ .leaf) "37" ⟨"active", 1, []⟩ (.node (.node .leaf "38" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "1", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "6", 0⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 5", "7", 0⟩, ⟨"§ 35", "2", 0⟩, ⟨"§ 35", "34", 0⟩, ⟨"§ 36", "2", 0⟩, ⟨"§ 36", "35", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5", "§ 1", "missing_para"⟩, ⟨"§ 5", "§ 3", "missing_para"⟩, ⟨"§ 5", "§ 6", "missing_para"⟩, ⟨"§ 5", "§ 2", "missing_para"⟩, ⟨"§ 5", "§ 7", "missing_para"⟩, ⟨"§ 35", "§ 2", "missing_para"⟩, ⟨"§ 35", "§ 34", "missing_para"⟩, ⟨"§ 36", "§ 2", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19120015330
