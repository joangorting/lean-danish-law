import DkLaw.Basic

namespace DkLaw.D.B20140041605
open DkLaw

def law : Law :=
  ⟨"B20140041605", "/eli/lta/2014/416", "BEKH",
   "Bekendtgørelse om betingelserne for og fremgangsmåden ved udbetaling af reintegrationsbistand", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 8, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 2", "13", 0⟩, ⟨"§ 3, stk. 3", "12", 0⟩, ⟨"§ 3, stk. 4", "8", 2⟩, ⟨"§ 4, stk. 7", "4", 1⟩, ⟨"§ 4, stk. 8", "6", 0⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 1", "6", 0⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 14", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140041605
