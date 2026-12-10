import DkLaw.Basic

namespace DkLaw.D.B20190080905
open DkLaw

def law : Law :=
  ⟨"B20190080905", "/eli/lta/2019/809", "BEKH",
   "Bekendtgørelse om regulering af ikkeerhvervsmæssig sejlads på søterritoriet med vandscootere m.v. og om lokale forskrifter om sejlads ved udlagte badeområder i badesæsonen", "Vandscooterbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "3", 2⟩, ⟨"§ 4, stk. 3", "2", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 5", "6", 0⟩, ⟨"§ 5", "13", 0⟩, ⟨"§ 6", "7", 0⟩, ⟨"§ 6", "8", 0⟩, ⟨"§ 6", "9", 0⟩, ⟨"§ 7, stk. 1", "1", 1⟩, ⟨"§ 7, stk. 1", "1", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 11", "12", 0⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 15, stk. 1", "2", 0⟩, ⟨"§ 15, stk. 1", "3", 0⟩, ⟨"§ 15, stk. 1", "4", 1⟩, ⟨"§ 15, stk. 1", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190080905
