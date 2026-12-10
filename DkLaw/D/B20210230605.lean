import DkLaw.Basic

namespace DkLaw.D.B20210230605
open DkLaw

def law : Law :=
  ⟨"B20210230605", "/eli/lta/2021/2306", "BEKH",
   "Bekendtgørelse om landsplandirektiv for arealer til erhverv i Tårnby Kommune og Dragør Kommune inden for støjrestriktionsområdet omkring Københavns Lufthavn i Kastrup", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 0⟩, ⟨"§ 8", "31", 0⟩, ⟨"§ 8", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8", "§ 31", "missing_para"⟩, ⟨"§ 8", "§ 16", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210230605
