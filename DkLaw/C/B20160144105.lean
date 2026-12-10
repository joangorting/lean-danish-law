import DkLaw.Basic
import DkLaw.D.A20150073630
import DkLaw.D.A20230146129

namespace DkLaw.C.B20160144105
open DkLaw

def extRefs_A20150073630_0 : List ExtParaRef := [⟨"§ 24, stk. 1", "A20150073630", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20150073630", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20150073630", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20150073630", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20150073630", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20150073630", "2", 5⟩, ⟨"Indledning (hjemmel)", "A20150073630", "4", 4⟩, ⟨"Indledning (hjemmel)", "A20150073630", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20150073630", "7", 2⟩]
def expectedExtFaults_A20150073630_0 : List ParaFault := []
theorem ext_verified_A20150073630_0 : checkExtParaRefsTo DkLaw.D.A20150073630.law extRefs_A20150073630_0 = expectedExtFaults_A20150073630_0 := by decide +kernel

def extRefs_A20230146129_0 : List ExtParaRef := [⟨"§ 15, stk. 1", "A20230146129", "35", 0⟩]
def expectedExtFaults_A20230146129_0 : List ParaFault := []
theorem ext_verified_A20230146129_0 : checkExtParaRefsTo DkLaw.D.A20230146129.law extRefs_A20230146129_0 = expectedExtFaults_A20230146129_0 := by decide +kernel

end DkLaw.C.B20160144105
