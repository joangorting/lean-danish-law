import DkLaw.Basic
import DkLaw.D.A20100153230
import DkLaw.D.A20150112329
import DkLaw.D.A20210112229

namespace DkLaw.C.B20200158705
open DkLaw

def extRefs_A20100153230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20100153230", "1", 2⟩]
def expectedExtFaults_A20100153230_0 : List ParaFault := []
theorem ext_verified_A20100153230_0 : checkExtParaRefsTo DkLaw.D.A20100153230.law extRefs_A20100153230_0 = expectedExtFaults_A20100153230_0 := by decide +kernel

def extRefs_A20150112329_0 : List ExtParaRef := [⟨"§ 1", "A20150112329", "1", 0⟩, ⟨"§ 11", "A20150112329", "3", 1⟩, ⟨"§ 22", "A20150112329", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20150112329", "2 a", 2⟩, ⟨"Indledning (hjemmel)", "A20150112329", "4", 2⟩]
def expectedExtFaults_A20150112329_0 : List ParaFault := []
theorem ext_verified_A20150112329_0 : checkExtParaRefsTo DkLaw.D.A20150112329.law extRefs_A20150112329_0 = expectedExtFaults_A20150112329_0 := by decide +kernel

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20210112229", "5", 0⟩, ⟨"§ 4, stk. 1", "A20210112229", "7", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

end DkLaw.C.B20200158705
