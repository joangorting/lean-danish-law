import DkLaw.Basic

namespace DkLaw.D.B20230164605
open DkLaw

def law : Law :=
  ⟨"B20230164605", "/eli/lta/2023/1646", "BEKH",
   "Bekendtgørelse om specialundervisning og anden specialpædagogisk bistand og kvalitetsaftaler m.v. i behandlings- og specialundervisningstilbud og på børne- og ungehjem", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 2, []⟩ (.node (.node .leaf "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 2, []⟩ .leaf)))) "24" ⟨"active", 5, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 3, []⟩ .leaf) "27" ⟨"active", 1, []⟩ (.node .leaf "28" ⟨"active", 1, []⟩ .leaf)) "29" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node .leaf "31" ⟨"active", 3, []⟩ .leaf))) "32" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 2", "4", 0⟩, ⟨"§ 2", "6", 0⟩, ⟨"§ 2", "9", 0⟩, ⟨"§ 2", "15", 0⟩, ⟨"§ 2", "18", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "13", 0⟩, ⟨"§ 7, stk. 2", "8", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "10", 0⟩, ⟨"§ 9, stk. 1", "12", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 12, stk. 2", "9", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 14, stk. 2", "17", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 17, stk. 1", "13", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 20, stk. 2", "21", 0⟩, ⟨"§ 28", "29", 2⟩, ⟨"§ 28", "29", 3⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 29, stk. 3", "29", 2⟩, ⟨"§ 31, stk. 1", "29", 1⟩, ⟨"§ 32, stk. 2", "28", 0⟩, ⟨"§ 32, stk. 2", "31", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230164605
