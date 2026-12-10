import DkLaw.Basic

namespace DkLaw.D.B20200139005
open DkLaw

def law : Law :=
  ⟨"B20200139005", "/eli/lta/2020/1390", "BEKH",
   "Bekendtgørelse om delegation af børne- og undervisningsministerens beføjelser i lov om befordringsrabat til uddannelsessøgende i ungdomsuddannelser m.v. og i lov om statens voksenuddannelsesstøtte", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 1", "2", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200139005
