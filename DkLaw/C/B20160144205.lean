import DkLaw.Basic
import DkLaw.D.A20150073630

namespace DkLaw.C.B20160144205
open DkLaw

def extRefs_A20150073630_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20150073630", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20150073630", "2", 5⟩]
def expectedExtFaults_A20150073630_0 : List ParaFault := []
theorem ext_verified_A20150073630_0 : checkExtParaRefsTo DkLaw.D.A20150073630.law extRefs_A20150073630_0 = expectedExtFaults_A20150073630_0 := by decide +kernel

end DkLaw.C.B20160144205
