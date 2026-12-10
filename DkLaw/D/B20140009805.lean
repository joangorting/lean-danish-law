import DkLaw.Basic

namespace DkLaw.D.B20140009805
open DkLaw

def law : Law :=
  ⟨"B20140009805", "/eli/lta/2014/98", "BEKH",
   "Bekendtgørelse om regnskab og revision m.v. af regnskaber for modtagere af tilskud fra Social-, Børne- og Integrationsministeriets puljer efter lov om udlodning af overskud fra lotteri samt heste- og ", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 5, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 6, []⟩ .leaf) "22" ⟨"active", 4, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "3", 2⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 1", "11", 0⟩, ⟨"§ 8, stk. 3", "2", 0⟩, ⟨"§ 8, stk. 3", "3", 0⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 14, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 2", "13", 2⟩, ⟨"§ 16, stk. 1", "17", 0⟩, ⟨"§ 16, stk. 1", "21", 0⟩, ⟨"§ 18, stk. 3", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140009805
