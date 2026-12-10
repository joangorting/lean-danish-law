import DkLaw.Basic
import DkLaw.D.A20200039029
import DkLaw.D.A20210112229
import DkLaw.D.A20250129829
import DkLaw.D.A20260046429

namespace DkLaw.C.B20230003505
open DkLaw

def extRefs_A20200039029_0 : List ExtParaRef := [⟨"§ 28, stk. 4", "A20200039029", "11 c", 4⟩, ⟨"§ 78, stk. 1", "A20200039029", "11", 1⟩, ⟨"§ 78, stk. 1", "A20200039029", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20200039029", "11 c", 5⟩, ⟨"Indledning (hjemmel)", "A20200039029", "11 f", 0⟩, ⟨"Indledning (hjemmel)", "A20200039029", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20200039029", "13", 2⟩]
def expectedExtFaults_A20200039029_0 : List ParaFault := []
theorem ext_verified_A20200039029_0 : checkExtParaRefsTo DkLaw.D.A20200039029.law extRefs_A20200039029_0 = expectedExtFaults_A20200039029_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20210112229", "6", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 31, stk. 7", "A20250129829", "544", 2⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260046429_0 : List ExtParaRef := [⟨"§ 33, stk. 1", "A20260046429", "18", 1⟩, ⟨"§ 33, stk. 1", "A20260046429", "1", 2⟩]
def expectedExtFaults_A20260046429_0 : List ParaFault := []
theorem ext_verified_A20260046429_0 : checkExtParaRefsTo DkLaw.D.A20260046429.law extRefs_A20260046429_0 = expectedExtFaults_A20260046429_0 := by decide +kernel

end DkLaw.C.B20230003505
