import DkLaw.Basic

namespace DkLaw.D.A19240007730
open DkLaw

def law : Law :=
  ⟨"A19240007730", "/eli/lta/1924/77", "LOVH",
   "Lov om Forhøjelse af Diget paa Manø og af Diget fra Vester Vedsted til Store Darum samt Anlæg af Havdiger paa Rømø og fra Store Darum til Tjæreborg Bakker (* 1) (* 2)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 8", "1", 0⟩, ⟨"§ 9", "2", 0⟩, ⟨"§ 9", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19240007730
