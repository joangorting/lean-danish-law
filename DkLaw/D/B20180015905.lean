import DkLaw.Basic

namespace DkLaw.D.B20180015905
open DkLaw

def law : Law :=
  ⟨"B20180015905", "/eli/lta/2018/159", "BEKH",
   "Bekendtgørelse om foranstaltninger til forebyggelse af kræftrisikoen ved arbejde med stoffer og materialer på luftfartsområdet", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf)) "20" ⟨"active", 1, []⟩ (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 3, []⟩ (.node .leaf "27" ⟨"active", 2, []⟩ .leaf)) "28" ⟨"active", 1, []⟩ (.node (.node .leaf "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "30" ⟨"active", 3, []⟩ .leaf))) "31" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "10", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 11, stk. 6", "13", 0⟩, ⟨"§ 11, stk. 6", "19", 0⟩, ⟨"§ 11, stk. 6", "11", 1⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 18, stk. 1", "11", 0⟩, ⟨"§ 19, stk. 1", "11", 0⟩, ⟨"§ 25", "26", 3⟩, ⟨"§ 26, stk. 1", "11", 0⟩, ⟨"§ 27, stk. 2", "26", 0⟩, ⟨"§ 31, stk. 1", "3", 0⟩, ⟨"§ 31, stk. 1", "11", 0⟩, ⟨"§ 31, stk. 1", "13", 0⟩, ⟨"§ 31, stk. 1", "25", 0⟩, ⟨"§ 31, stk. 1", "28", 0⟩, ⟨"§ 31, stk. 1", "29", 0⟩, ⟨"§ 31, stk. 2", "3", 0⟩, ⟨"§ 31, stk. 2", "11", 0⟩, ⟨"§ 31, stk. 2", "13", 0⟩, ⟨"§ 31, stk. 2", "25", 0⟩, ⟨"§ 31, stk. 2", "28", 0⟩, ⟨"§ 31, stk. 2", "30", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180015905
