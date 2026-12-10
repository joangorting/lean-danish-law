import DkLaw.Basic

namespace DkLaw.D.B20160139105
open DkLaw

def law : Law :=
  ⟨"B20160139105", "/eli/lta/2016/1391", "BEKH",
   "Bekendtgørelse om en godkendelsesordning for virksomheder, der leverer rådgivning og projektstyring m.v. i forbindelse med energirenovering af bygninger", "Bedre Bolig",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 7, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)) "23" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 7, []⟩ (.node .leaf "27" ⟨"active", 3, []⟩ .leaf)))) "28" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 2, []⟩ .leaf)) "33" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 2, []⟩ .leaf) "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 1, []⟩ (.node .leaf "37" ⟨"active", 1, []⟩ .leaf))) "38" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "39" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf) "40" ⟨"active", 1, []⟩ (.node .leaf "41" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 5, stk. 5", "5", 1⟩, ⟨"§ 6, stk. 1", "2", 1⟩, ⟨"§ 6, stk. 1", "2", 2⟩, ⟨"§ 6, stk. 2", "13", 5⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 9, stk. 1", "13", 5⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 5", "9", 1⟩, ⟨"§ 18, stk. 2", "5", 2⟩, ⟨"§ 19, stk. 1", "5", 5⟩, ⟨"§ 19, stk. 2", "5", 5⟩, ⟨"§ 21, stk. 2", "5", 1⟩, ⟨"§ 22", "5", 1⟩, ⟨"§ 24, stk. 1", "18", 0⟩, ⟨"§ 24, stk. 1", "19", 0⟩, ⟨"§ 26, stk. 7", "26", 6⟩, ⟨"§ 26, stk. 7", "26", 5⟩, ⟨"§ 38, stk. 1", "4", 2⟩, ⟨"§ 38, stk. 2", "4", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160139105
