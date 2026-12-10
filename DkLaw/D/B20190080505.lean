import DkLaw.Basic

namespace DkLaw.D.B20190080505
open DkLaw

def law : Law :=
  ⟨"B20190080505", "/eli/lta/2019/805", "BEKH",
   "Bekendtgørelse om andres brug af anlæg til indvinding, behandling og transport m.v. af kulbrinter (tredjepartsadgang)", "Tredjepartsadgangsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 2", "11", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "10", 0⟩, ⟨"§ 9, stk. 3", "8", 0⟩, ⟨"§ 9, stk. 5", "9", 4⟩, ⟨"§ 9, stk. 6", "9", 5⟩, ⟨"§ 10, stk. 1", "10", 2⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 12, stk. 1", "4", 0⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 15", "10", 2⟩, ⟨"§ 16", "10", 1⟩, ⟨"§ 16", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190080505
