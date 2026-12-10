import DkLaw.Basic

namespace DkLaw.D.B20210197005
open DkLaw

def law : Law :=
  ⟨"B20210197005", "/eli/lta/2021/1970", "BEKH",
   "Bekendtgørelse om hjemrejsekontrakt for udlændinge over 18 år som ikke har ret til at opholde sig her i landet og er omfattet af udlændingelovens § 42 a, stk. 1, 1. pkt. eller stk. 2, jf. stk. 3", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 3, []⟩ (.node .leaf "22" ⟨"active", 6, []⟩ .leaf)) "23" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 2, []⟩ .leaf)))) "28" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "30" ⟨"active", 2, []⟩ (.node .leaf "31" ⟨"active", 3, []⟩ .leaf)) "32" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 2, []⟩ .leaf) "35" ⟨"active", 1, []⟩ (.node .leaf "36" ⟨"active", 1, []⟩ .leaf))) "37" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "38" ⟨"active", 5, []⟩ .leaf) "39" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "40" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 11, stk. 2", "10", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 17", "10", 0⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 22, stk. 4", "22", 1⟩, ⟨"§ 32", "1", 0⟩, ⟨"§ 33", "1", 0⟩, ⟨"§ 33", "20", 1⟩, ⟨"§ 33", "20", 3⟩, ⟨"§ 33", "21", 1⟩, ⟨"§ 33", "22", 0⟩, ⟨"§ 34, stk. 1", "1", 0⟩, ⟨"§ 34, stk. 1", "20", 2⟩, ⟨"§ 34, stk. 2", "1", 0⟩, ⟨"§ 34, stk. 2", "23", 0⟩, ⟨"§ 37, stk. 1", "1", 0⟩, ⟨"§ 37, stk. 1", "31", 0⟩, ⟨"§ 37, stk. 2", "31", 0⟩, ⟨"§ 37, stk. 3", "37", 2⟩, ⟨"§ 38, stk. 3", "31", 0⟩, ⟨"§ 38, stk. 4", "31", 0⟩, ⟨"§ 39, stk. 1", "32", 0⟩, ⟨"§ 39, stk. 1", "37", 0⟩, ⟨"§ 40, stk. 2", "5", 0⟩, ⟨"§ 40, stk. 3", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210197005
