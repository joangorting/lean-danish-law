import DkLaw.Basic

namespace DkLaw.D.B20240082605
open DkLaw

def law : Law :=
  ⟨"B20240082605", "/eli/lta/2024/826", "BEKH",
   "Bekendtgørelse om sygehusapotekernes direkte udlevering af lægemidler til patienter i sygehusbehandling", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 6", "2", 1⟩, ⟨"§ 9, stk. 5", "3", 1⟩, ⟨"§ 12, stk. 1", "2", 1⟩, ⟨"§ 12, stk. 2", "2", 1⟩, ⟨"§ 12, stk. 3", "2", 1⟩, ⟨"§ 12, stk. 4", "2", 1⟩, ⟨"§ 12, stk. 4", "15", 0⟩, ⟨"§ 15, stk. 2", "6", 3⟩, ⟨"§ 15, stk. 3", "2", 1⟩, ⟨"§ 18, stk. 1", "2", 1⟩, ⟨"§ 18, stk. 1", "2", 2⟩, ⟨"§ 18, stk. 1", "3", 0⟩, ⟨"§ 18, stk. 1", "8", 0⟩, ⟨"§ 18, stk. 1", "9", 2⟩, ⟨"§ 18, stk. 1", "9", 3⟩, ⟨"§ 18, stk. 1", "9", 4⟩, ⟨"§ 18, stk. 1", "9", 5⟩, ⟨"§ 18, stk. 1", "10", 0⟩, ⟨"§ 18, stk. 1", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 15, stk. 2", "§ 6, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240082605
