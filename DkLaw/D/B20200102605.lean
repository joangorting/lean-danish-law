import DkLaw.Basic

namespace DkLaw.D.B20200102605
open DkLaw

def law : Law :=
  ⟨"B20200102605", "/eli/lta/2020/1026", "BEKH",
   "Bekendtgørelse for Grønland om betaling for kontrol i virksomheder, som fremstiller fiskemel, fiskeolie, tørfisk og ferske fiskeprodukter som ikke er bestemt til konsum og virksomheder, herunder fartø", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200102605
