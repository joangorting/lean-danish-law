import DkLaw.Basic
import DkLaw.D.A19530016930
import DkLaw.D.A20210112229

namespace DkLaw.C.A20230143229
open DkLaw

def extRefs_A19530016930_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A19530016930", "30", 0⟩, ⟨"§ 5, stk. 1", "A19530016930", "33", 0⟩, ⟨"§ 77", "A19530016930", "29", 2⟩, ⟨"§ 77", "A19530016930", "88", 0⟩, ⟨"§ 77", "A19530016930", "20", 2⟩, ⟨"§ 77", "A19530016930", "42", 0⟩, ⟨"§ 79", "A19530016930", "20", 2⟩, ⟨"§ 79", "A19530016930", "42", 0⟩]
def expectedExtFaults_A19530016930_0 : List ParaFault := []
theorem ext_verified_A19530016930_0 : checkExtParaRefsTo DkLaw.D.A19530016930.law extRefs_A19530016930_0 = expectedExtFaults_A19530016930_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 2", "A20210112229", "6", 0⟩, ⟨"§ 18, stk. 2", "A20210112229", "6", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

end DkLaw.C.A20230143229
