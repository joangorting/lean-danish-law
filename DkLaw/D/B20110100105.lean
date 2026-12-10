import DkLaw.Basic

namespace DkLaw.D.B20110100105
open DkLaw

def law : Law :=
  ⟨"B20110100105", "/eli/lta/2011/1001", "BEKH",
   "Bekendtgørelse om transmissionsvirksomheders og Energinet.dk’s forpligtelser ved valg af ISO-optionen og certificering af Energinet.dk som uafhængig systemoperatør", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 3", "6", 0⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 5", "2", 3⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 2", "4", 0⟩, ⟨"§ 9", "6", 0⟩, ⟨"§ 9", "3", 0⟩, ⟨"§ 10", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110100105
