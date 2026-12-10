import DkLaw.Basic

namespace DkLaw.D.B20150040505
open DkLaw

def law : Law :=
  ⟨"B20150040505", "/eli/lta/2015/405", "BEKH",
   "Bekendtgørelse om adgangen til kontakt til medierne for indsatte i kriminalforsorgens institutioner", "Mediebekendtgørelsen",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "3", 3⟩, ⟨"§ 4, stk. 1", "5", 1⟩, ⟨"§ 4, stk. 1", "5", 2⟩, ⟨"§ 4, stk. 2", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150040505
