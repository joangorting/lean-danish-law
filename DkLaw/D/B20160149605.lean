import DkLaw.Basic

namespace DkLaw.D.B20160149605
open DkLaw

def law : Law :=
  ⟨"B20160149605", "/eli/lta/2016/1496", "BEKH",
   "Bekendtgørelse om lægers anmeldelse til Landspatientregisteret af behandling udført på private sygehuse og klinikker og af mandlige omskæringer udført uden for sygehuse og klinikker", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 2", "5", 3⟩, ⟨"§ 6, stk. 2", "5", 4⟩, ⟨"§ 6, stk. 2", "5", 5⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 1", "5", 0⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 1", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160149605
