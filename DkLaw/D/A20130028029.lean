import DkLaw.Basic

namespace DkLaw.D.A20130028029
open DkLaw

def law : Law :=
  ⟨"A20130028029", "/eli/lta/2013/280", "LBKH",
   "Bekendtgørelse af lov om invalideforsørgelse", "Invalideforsørgelsesloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 3, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "27 a" ⟨"active", 4, []⟩ .leaf) "27 b" ⟨"active", 2, []⟩ (.node .leaf "28" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 10", "7", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 17", "10", 0⟩, ⟨"§ 17", "15", 0⟩, ⟨"§ 17", "16", 0⟩, ⟨"§ 20, stk. 2", "13", 0⟩, ⟨"§ 21, stk. 3", "10", 0⟩, ⟨"§ 22", "19", 2⟩, ⟨"§ 27 a, stk. 3", "27 a", 1⟩, ⟨"§ 27 a, stk. 3", "27 a", 2⟩, ⟨"§ 27 b, stk. 1", "27 a", 4⟩, ⟨"§ 27 b, stk. 2", "27 b", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20130028029
