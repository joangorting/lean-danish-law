import DkLaw.Basic

namespace DkLaw.D.B19910095305
open DkLaw

def law : Law :=
  ⟨"B19910095305", "/eli/lta/1991/953", "BEKH",
   "Bekendtgørelse om sejlads på Limfjorden mellem Egholm og Kattegat", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "8 a", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 8 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19910095305
