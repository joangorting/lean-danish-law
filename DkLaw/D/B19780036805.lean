import DkLaw.Basic

namespace DkLaw.D.B19780036805
open DkLaw

def law : Law :=
  ⟨"B19780036805", "/eli/lta/1978/368", "BEKH",
   "Bekendtgørelse om begrænsning i tandlægernes virksomhedsområde.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "1", 0⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 3", "2", 2⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 5", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 2", "missing_para"⟩, ⟨"§ 3", "§ 2", "missing_para"⟩, ⟨"§ 4", "§ 2", "missing_para"⟩, ⟨"§ 5", "§ 2", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19780036805
