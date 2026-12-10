import DkLaw.Basic
import DkLaw.D.A20190076629
import DkLaw.D.A20190077229
import DkLaw.D.A20250129829

namespace DkLaw.C.B20250110305
open DkLaw

def extRefs_A20190076629_0 : List ExtParaRef := [⟨"§ 8", "A20190076629", "37", 0⟩, ⟨"§ 9", "A20190076629", "42", 0⟩]
def expectedExtFaults_A20190076629_0 : List ParaFault := []
theorem ext_verified_A20190076629_0 : checkExtParaRefsTo DkLaw.D.A20190076629.law extRefs_A20190076629_0 = expectedExtFaults_A20190076629_0 := by decide +kernel

def extRefs_A20190077229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20190077229", "30 a", 0⟩, ⟨"§ 1, stk. 1", "A20190077229", "10", 0⟩, ⟨"§ 2, stk. 1", "A20190077229", "3 d", 0⟩, ⟨"§ 2, stk. 2", "A20190077229", "3 d", 0⟩, ⟨"§ 5, stk. 1", "A20190077229", "30 e", 0⟩, ⟨"§ 10", "A20190077229", "33", 2⟩, ⟨"Indledning (hjemmel)", "A20190077229", "33", 1⟩, ⟨"Indledning (hjemmel)", "A20190077229", "33", 2⟩]
def expectedExtFaults_A20190077229_0 : List ParaFault := [⟨"§ 1, stk. 1", "A20190077229 § 30 a", "missing_para"⟩, ⟨"§ 2, stk. 1", "A20190077229 § 3 d", "missing_para"⟩, ⟨"§ 2, stk. 2", "A20190077229 § 3 d", "missing_para"⟩, ⟨"§ 5, stk. 1", "A20190077229 § 30 e", "missing_para"⟩]
theorem ext_verified_A20190077229_0 : checkExtParaRefsTo DkLaw.D.A20190077229.law extRefs_A20190077229_0 = expectedExtFaults_A20190077229_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 5, stk. 3", "A20250129829", "456 a", 3⟩, ⟨"§ 7", "A20250129829", "456 a", 3⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20250110305
