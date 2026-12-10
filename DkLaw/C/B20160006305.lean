import DkLaw.Basic
import DkLaw.D.A20130068029
import DkLaw.D.A20150187130
import DkLaw.D.A20210112229

namespace DkLaw.C.B20160006305
open DkLaw

def extRefs_A20130068029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20130068029", "1", 2⟩, ⟨"§ 1, stk. 2", "A20130068029", "1", 3⟩, ⟨"§ 6, stk. 1", "A20130068029", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20130068029", "1", 5⟩, ⟨"Indledning (hjemmel)", "A20130068029", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20130068029", "4", 3⟩, ⟨"Indledning (hjemmel)", "A20130068029", "4 e", 0⟩, ⟨"Indledning (hjemmel)", "A20130068029", "8", 3⟩]
def expectedExtFaults_A20130068029_0 : List ParaFault := [⟨"§ 6, stk. 1", "A20130068029 § 2", "repealed_para"⟩, ⟨"Indledning (hjemmel)", "A20130068029 § 2", "repealed_para"⟩]
theorem ext_verified_A20130068029_0 : checkExtParaRefsTo DkLaw.D.A20130068029.law extRefs_A20130068029_0 = expectedExtFaults_A20130068029_0 := by decide +kernel

def extRefs_A20150187130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20150187130", "9", 3⟩, ⟨"Indledning (hjemmel)", "A20150187130", "9", 4⟩]
def expectedExtFaults_A20150187130_0 : List ParaFault := []
theorem ext_verified_A20150187130_0 : checkExtParaRefsTo DkLaw.D.A20150187130.law extRefs_A20150187130_0 = expectedExtFaults_A20150187130_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 1, stk. 1", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

end DkLaw.C.B20160006305
