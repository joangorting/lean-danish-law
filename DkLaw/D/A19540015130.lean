import DkLaw.Basic

namespace DkLaw.D.A19540015130
open DkLaw

def law : Law :=
  ⟨"A19540015130", "/eli/lta/1954/151", "LOVH",
   "Lov om jernbanedrift på Lolland-Falster", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "16", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 5", "5", 1⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 7", "1", 0⟩, ⟨"§ 7", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 16", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19540015130
