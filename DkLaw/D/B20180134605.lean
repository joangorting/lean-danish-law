import DkLaw.Basic

namespace DkLaw.D.B20180134605
open DkLaw

def law : Law :=
  ⟨"B20180134605", "/eli/lta/2018/1346", "BEKH",
   "Bekendtgørelse om udnævnelse og afskedigelse af tjenestemænd i lønramme 1-35 i kriminalforsorgen", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180134605
