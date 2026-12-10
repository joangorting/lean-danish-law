import DkLaw.Basic

namespace DkLaw.D.B20100045405
open DkLaw

def law : Law :=
  ⟨"B20100045405", "/eli/lta/2010/454", "BEKH",
   "Bekendtgørelse for Færøerne om behandling af værgemåls- og værgesager samt om faste værger og værgens vederlag m.v. (Sagsbehandlingsbekendtgørelse)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 4, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 7, stk. 2", "2", 0⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 7, stk. 3", "2", 0⟩, ⟨"§ 7, stk. 3", "3", 0⟩, ⟨"§ 7, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 3", "4", 0⟩, ⟨"§ 7, stk. 3", "5", 0⟩, ⟨"§ 11, stk. 1", "9", 2⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 15", "12", 0⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 19, stk. 1", "18", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100045405
