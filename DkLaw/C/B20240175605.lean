import DkLaw.Basic
import DkLaw.D.A20190076629
import DkLaw.D.A20210112229
import DkLaw.D.A20260066229

namespace DkLaw.C.B20240175605
open DkLaw

def extRefs_A20190076629_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20190076629", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20190076629", "14", 2⟩]
def expectedExtFaults_A20190076629_0 : List ParaFault := []
theorem ext_verified_A20190076629_0 : checkExtParaRefsTo DkLaw.D.A20190076629.law extRefs_A20190076629_0 = expectedExtFaults_A20190076629_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 4", "A20210112229", "35", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20260066229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260066229", "9", 0⟩, ⟨"§ 1, stk. 1", "A20260066229", "10", 0⟩, ⟨"§ 1, stk. 1", "A20260066229", "13", 1⟩, ⟨"§ 1, stk. 1", "A20260066229", "31", 2⟩, ⟨"§ 1, stk. 1", "A20260066229", "31", 3⟩, ⟨"§ 2", "A20260066229", "9", 0⟩, ⟨"§ 2", "A20260066229", "10", 0⟩, ⟨"§ 2", "A20260066229", "13", 1⟩, ⟨"§ 3, stk. 1", "A20260066229", "13", 2⟩, ⟨"§ 5, stk. 1", "A20260066229", "13", 2⟩, ⟨"§ 5, stk. 1", "A20260066229", "36", 1⟩, ⟨"§ 5, stk. 1", "A20260066229", "14", 0⟩, ⟨"§ 5, stk. 2", "A20260066229", "13", 2⟩, ⟨"§ 6, stk. 1", "A20260066229", "15", 0⟩, ⟨"§ 6, stk. 1", "A20260066229", "15 a", 0⟩, ⟨"§ 6, stk. 1", "A20260066229", "16", 0⟩, ⟨"§ 6, stk. 3", "A20260066229", "15", 0⟩, ⟨"§ 6, stk. 3", "A20260066229", "15 a", 0⟩, ⟨"§ 6, stk. 3", "A20260066229", "36", 1⟩, ⟨"§ 6, stk. 3", "A20260066229", "14", 0⟩, ⟨"§ 7, stk. 1", "A20260066229", "26", 0⟩, ⟨"§ 7, stk. 1", "A20260066229", "28", 0⟩, ⟨"§ 7, stk. 2", "A20260066229", "29", 0⟩, ⟨"§ 8, stk. 1", "A20260066229", "29 a", 0⟩, ⟨"§ 13", "A20260066229", "18", 0⟩, ⟨"Indledning (hjemmel)", "A20260066229", "42", 0⟩, ⟨"Indledning (hjemmel)", "A20260066229", "45", 3⟩]
def expectedExtFaults_A20260066229_0 : List ParaFault := []
theorem ext_verified_A20260066229_0 : checkExtParaRefsTo DkLaw.D.A20260066229.law extRefs_A20260066229_0 = expectedExtFaults_A20260066229_0 := by decide +kernel

end DkLaw.C.B20240175605
